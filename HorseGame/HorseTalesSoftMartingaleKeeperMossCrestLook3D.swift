import SceneKit
import UIKit

/// Soft HT SoftMartingaleKeeperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleKeeperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYKBlooms(on: root)
        addHYKStems(on: root)
        addHYKLeaves(on: root)
        addHYKBees(on: root)
        addHYKDew(on: root)
        addHYKGrass(on: root)
        addHYKButterfly(on: root)
        addHYKStone(on: root)
        addHYKSoil(on: root)
        addHYKCloth(on: root)
        addHYKBase(on: root)
        addHYKShadow(on: root)
        polishSoftMartingaleKeeperMossCrestMaterials(on: root)
    }

    private static func addHYKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleKeeperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYKStems(on root: SCNNode) {
        if root.childNode(withName: "htHYKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleKeeperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleKeeperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYKBees(on root: SCNNode) {
        if root.childNode(withName: "htHYKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleKeeperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYKDew(on root: SCNNode) {
        if root.childNode(withName: "htHYKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleKeeperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleKeeperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleKeeperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYKStone(on root: SCNNode) {
        if root.childNode(withName: "htHYKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleKeeperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingaleKeeperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingaleKeeperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYKBase(on root: SCNNode) {
        if root.childNode(withName: "htHYKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingaleKeeperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingaleKeeperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleKeeperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
