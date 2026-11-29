import SceneKit
import UIKit

/// Soft HT SoftHardRedRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardRedRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAENBlooms(on: root)
        addAENStems(on: root)
        addAENLeaves(on: root)
        addAENBees(on: root)
        addAENDew(on: root)
        addAENGrass(on: root)
        addAENButterfly(on: root)
        addAENStone(on: root)
        addAENSoil(on: root)
        addAENCloth(on: root)
        addAENBase(on: root)
        addAENShadow(on: root)
        polishSoftHardRedRowMossCrestMaterials(on: root)
    }

    private static func addAENBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAENBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAENBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardRedRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAENStems(on root: SCNNode) {
        if root.childNode(withName: "htAENStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAENStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardRedRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAENLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAENLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAENLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardRedRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAENBees(on root: SCNNode) {
        if root.childNode(withName: "htAENBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAENBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardRedRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAENDew(on root: SCNNode) {
        if root.childNode(withName: "htAENDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAENDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardRedRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAENGrass(on root: SCNNode) {
        if root.childNode(withName: "htAENGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAENGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardRedRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAENButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAENButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAENButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardRedRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAENStone(on root: SCNNode) {
        if root.childNode(withName: "htAENStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAENStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardRedRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAENSoil(on root: SCNNode) {
        if root.childNode(withName: "htAENSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAENSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHardRedRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAENCloth(on root: SCNNode) {
        if root.childNode(withName: "htAENCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAENCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHardRedRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAENBase(on root: SCNNode) {
        if root.childNode(withName: "htAENBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAENBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHardRedRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAENShadow(on root: SCNNode) {
        if root.childNode(withName: "htAENShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAENShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHardRedRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardRedRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
