import SceneKit
import UIKit

/// Soft HT SoftTackRoomClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHITBlooms(on: root)
        addHITStems(on: root)
        addHITLeaves(on: root)
        addHITBees(on: root)
        addHITDew(on: root)
        addHITGrass(on: root)
        addHITButterfly(on: root)
        addHITStone(on: root)
        addHITSoil(on: root)
        addHITCloth(on: root)
        addHITBase(on: root)
        addHITShadow(on: root)
        polishSoftTackRoomClockMossCrestMaterials(on: root)
    }

    private static func addHITBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHITBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHITBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHITStems(on root: SCNNode) {
        if root.childNode(withName: "htHITStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHITStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHITLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHITLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHITLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHITBees(on root: SCNNode) {
        if root.childNode(withName: "htHITBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHITBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHITDew(on root: SCNNode) {
        if root.childNode(withName: "htHITDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHITDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHITGrass(on root: SCNNode) {
        if root.childNode(withName: "htHITGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHITGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHITButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHITButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHITButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHITStone(on root: SCNNode) {
        if root.childNode(withName: "htHITStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHITStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHITSoil(on root: SCNNode) {
        if root.childNode(withName: "htHITSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHITSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHITCloth(on root: SCNNode) {
        if root.childNode(withName: "htHITCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHITCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHITBase(on root: SCNNode) {
        if root.childNode(withName: "htHITBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHITBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHITShadow(on root: SCNNode) {
        if root.childNode(withName: "htHITShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHITShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
