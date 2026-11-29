import SceneKit
import UIKit

/// Soft HT SoftCoralLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoralLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCozBlooms(on: root)
        addCozStems(on: root)
        addCozLeaves(on: root)
        addCozBees(on: root)
        addCozDew(on: root)
        addCozGrass(on: root)
        addCozButterfly(on: root)
        addCozStone(on: root)
        addCozSoil(on: root)
        addCozCloth(on: root)
        addCozBase(on: root)
        addCozShadow(on: root)
        polishSoftCoralLichenCrestMaterials(on: root)
    }

    private static func addCozBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCozBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCozBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoralLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCozStems(on root: SCNNode) {
        if root.childNode(withName: "htCozStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCozStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoralLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCozLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCozLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCozLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoralLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCozBees(on root: SCNNode) {
        if root.childNode(withName: "htCozBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCozBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoralLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCozDew(on root: SCNNode) {
        if root.childNode(withName: "htCozDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCozDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoralLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCozGrass(on root: SCNNode) {
        if root.childNode(withName: "htCozGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCozGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoralLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCozButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCozButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCozButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoralLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCozStone(on root: SCNNode) {
        if root.childNode(withName: "htCozStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCozStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoralLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCozSoil(on root: SCNNode) {
        if root.childNode(withName: "htCozSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCozSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoralLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCozCloth(on root: SCNNode) {
        if root.childNode(withName: "htCozCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCozCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoralLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCozBase(on root: SCNNode) {
        if root.childNode(withName: "htCozBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCozBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoralLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCozShadow(on root: SCNNode) {
        if root.childNode(withName: "htCozShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCozShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoralLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoralLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
