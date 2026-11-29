import SceneKit
import UIKit

/// Soft HT SoftSneezeweedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSneezeweedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSzxBlooms(on: root)
        addSzxStems(on: root)
        addSzxLeaves(on: root)
        addSzxBees(on: root)
        addSzxDew(on: root)
        addSzxGrass(on: root)
        addSzxButterfly(on: root)
        addSzxStone(on: root)
        addSzxSoil(on: root)
        addSzxCloth(on: root)
        addSzxBase(on: root)
        addSzxShadow(on: root)
        polishSoftSneezeweedCrestMaterials(on: root)
    }

    private static func addSzxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSzxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSneezeweedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzxStems(on root: SCNNode) {
        if root.childNode(withName: "htSzxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSneezeweedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSzxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSzxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSneezeweedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSzxBees(on root: SCNNode) {
        if root.childNode(withName: "htSzxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSneezeweedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzxDew(on root: SCNNode) {
        if root.childNode(withName: "htSzxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSneezeweedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSzxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSzxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSneezeweedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSzxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSzxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSneezeweedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzxStone(on root: SCNNode) {
        if root.childNode(withName: "htSzxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSneezeweedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSzxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSzxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSneezeweedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSzxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSneezeweedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzxBase(on root: SCNNode) {
        if root.childNode(withName: "htSzxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSneezeweedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSzxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSneezeweedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSneezeweedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
