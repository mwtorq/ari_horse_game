import SceneKit
import UIKit

/// Soft HT SoftCornerFeederMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornerFeederMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUVBlooms(on: root)
        addAUVStems(on: root)
        addAUVLeaves(on: root)
        addAUVBees(on: root)
        addAUVDew(on: root)
        addAUVGrass(on: root)
        addAUVButterfly(on: root)
        addAUVStone(on: root)
        addAUVSoil(on: root)
        addAUVCloth(on: root)
        addAUVBase(on: root)
        addAUVShadow(on: root)
        polishSoftCornerFeederMossCrestMaterials(on: root)
    }

    private static func addAUVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUVBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornerFeederMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUVStems(on root: SCNNode) {
        if root.childNode(withName: "htAUVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUVStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornerFeederMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUVLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornerFeederMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUVBees(on root: SCNNode) {
        if root.childNode(withName: "htAUVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUVBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornerFeederMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUVDew(on root: SCNNode) {
        if root.childNode(withName: "htAUVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUVDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornerFeederMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUVGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornerFeederMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUVButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornerFeederMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUVStone(on root: SCNNode) {
        if root.childNode(withName: "htAUVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUVStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornerFeederMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUVSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCornerFeederMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUVCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCornerFeederMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUVBase(on root: SCNNode) {
        if root.childNode(withName: "htAUVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUVBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCornerFeederMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUVShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCornerFeederMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornerFeederMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
