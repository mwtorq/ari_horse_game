import SceneKit
import UIKit

/// Soft HT SoftMudRoomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMudRoomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARTBlooms(on: root)
        addARTStems(on: root)
        addARTLeaves(on: root)
        addARTBees(on: root)
        addARTDew(on: root)
        addARTGrass(on: root)
        addARTButterfly(on: root)
        addARTStone(on: root)
        addARTSoil(on: root)
        addARTCloth(on: root)
        addARTBase(on: root)
        addARTShadow(on: root)
        polishSoftMudRoomMossCrestMaterials(on: root)
    }

    private static func addARTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMudRoomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARTStems(on root: SCNNode) {
        if root.childNode(withName: "htARTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMudRoomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMudRoomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARTBees(on root: SCNNode) {
        if root.childNode(withName: "htARTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMudRoomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARTDew(on root: SCNNode) {
        if root.childNode(withName: "htARTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMudRoomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARTGrass(on root: SCNNode) {
        if root.childNode(withName: "htARTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMudRoomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMudRoomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARTStone(on root: SCNNode) {
        if root.childNode(withName: "htARTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMudRoomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARTSoil(on root: SCNNode) {
        if root.childNode(withName: "htARTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMudRoomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARTCloth(on root: SCNNode) {
        if root.childNode(withName: "htARTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMudRoomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARTBase(on root: SCNNode) {
        if root.childNode(withName: "htARTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMudRoomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARTShadow(on root: SCNNode) {
        if root.childNode(withName: "htARTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMudRoomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMudRoomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
