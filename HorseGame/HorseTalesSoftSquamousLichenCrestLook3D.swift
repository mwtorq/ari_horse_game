import SceneKit
import UIKit

/// Soft HT SoftSquamousLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquamousLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSewBlooms(on: root)
        addSewStems(on: root)
        addSewLeaves(on: root)
        addSewBees(on: root)
        addSewDew(on: root)
        addSewGrass(on: root)
        addSewButterfly(on: root)
        addSewStone(on: root)
        addSewSoil(on: root)
        addSewCloth(on: root)
        addSewBase(on: root)
        addSewShadow(on: root)
        polishSoftSquamousLichenCrestMaterials(on: root)
    }

    private static func addSewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSewBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquamousLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSewStems(on root: SCNNode) {
        if root.childNode(withName: "htSewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSewStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquamousLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSewLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquamousLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSewBees(on root: SCNNode) {
        if root.childNode(withName: "htSewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSewBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquamousLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSewDew(on root: SCNNode) {
        if root.childNode(withName: "htSewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSewDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquamousLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSewGrass(on root: SCNNode) {
        if root.childNode(withName: "htSewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSewGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquamousLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSewButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquamousLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSewStone(on root: SCNNode) {
        if root.childNode(withName: "htSewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSewStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquamousLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSewSoil(on root: SCNNode) {
        if root.childNode(withName: "htSewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSewSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSquamousLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSewCloth(on root: SCNNode) {
        if root.childNode(withName: "htSewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSewCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSquamousLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSewBase(on root: SCNNode) {
        if root.childNode(withName: "htSewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSewBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSquamousLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSewShadow(on root: SCNNode) {
        if root.childNode(withName: "htSewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSewShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSquamousLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquamousLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
