import SceneKit
import UIKit

/// Soft HT SoftDriftwoodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDriftwoodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIleBlooms(on: root)
        addIleStems(on: root)
        addIleLeaves(on: root)
        addIleBees(on: root)
        addIleDew(on: root)
        addIleGrass(on: root)
        addIleButterfly(on: root)
        addIleStone(on: root)
        addIleSoil(on: root)
        addIleCloth(on: root)
        addIleBase(on: root)
        addIleShadow(on: root)
        polishSoftDriftwoodMossCrestMaterials(on: root)
    }

    private static func addIleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIleBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDriftwoodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIleStems(on root: SCNNode) {
        if root.childNode(withName: "htIleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIleStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDriftwoodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIleLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDriftwoodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIleBees(on root: SCNNode) {
        if root.childNode(withName: "htIleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIleBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDriftwoodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIleDew(on root: SCNNode) {
        if root.childNode(withName: "htIleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIleDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDriftwoodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIleGrass(on root: SCNNode) {
        if root.childNode(withName: "htIleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIleGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDriftwoodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIleButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDriftwoodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIleStone(on root: SCNNode) {
        if root.childNode(withName: "htIleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIleStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDriftwoodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIleSoil(on root: SCNNode) {
        if root.childNode(withName: "htIleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIleSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDriftwoodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIleCloth(on root: SCNNode) {
        if root.childNode(withName: "htIleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIleCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDriftwoodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIleBase(on root: SCNNode) {
        if root.childNode(withName: "htIleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIleBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDriftwoodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIleShadow(on root: SCNNode) {
        if root.childNode(withName: "htIleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIleShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDriftwoodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDriftwoodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
