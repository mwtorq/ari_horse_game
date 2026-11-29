import SceneKit
import UIKit

/// Soft HT SoftFeedRoomLadderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomLadderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGTBlooms(on: root)
        addHGTStems(on: root)
        addHGTLeaves(on: root)
        addHGTBees(on: root)
        addHGTDew(on: root)
        addHGTGrass(on: root)
        addHGTButterfly(on: root)
        addHGTStone(on: root)
        addHGTSoil(on: root)
        addHGTCloth(on: root)
        addHGTBase(on: root)
        addHGTShadow(on: root)
        polishSoftFeedRoomLadderMossCrestMaterials(on: root)
    }

    private static func addHGTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomLadderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGTStems(on root: SCNNode) {
        if root.childNode(withName: "htHGTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomLadderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomLadderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGTBees(on root: SCNNode) {
        if root.childNode(withName: "htHGTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomLadderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGTDew(on root: SCNNode) {
        if root.childNode(withName: "htHGTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomLadderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomLadderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomLadderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGTStone(on root: SCNNode) {
        if root.childNode(withName: "htHGTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomLadderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomLadderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomLadderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGTBase(on root: SCNNode) {
        if root.childNode(withName: "htHGTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomLadderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeedRoomLadderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomLadderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
