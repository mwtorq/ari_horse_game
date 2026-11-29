import SceneKit
import UIKit

/// Soft HT SoftCoolantJugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoolantJugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDTBlooms(on: root)
        addEDTStems(on: root)
        addEDTLeaves(on: root)
        addEDTBees(on: root)
        addEDTDew(on: root)
        addEDTGrass(on: root)
        addEDTButterfly(on: root)
        addEDTStone(on: root)
        addEDTSoil(on: root)
        addEDTCloth(on: root)
        addEDTBase(on: root)
        addEDTShadow(on: root)
        polishSoftCoolantJugMossCrestMaterials(on: root)
    }

    private static func addEDTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoolantJugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDTStems(on root: SCNNode) {
        if root.childNode(withName: "htEDTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoolantJugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoolantJugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDTBees(on root: SCNNode) {
        if root.childNode(withName: "htEDTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoolantJugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDTDew(on root: SCNNode) {
        if root.childNode(withName: "htEDTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoolantJugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoolantJugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoolantJugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDTStone(on root: SCNNode) {
        if root.childNode(withName: "htEDTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoolantJugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoolantJugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoolantJugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDTBase(on root: SCNNode) {
        if root.childNode(withName: "htEDTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoolantJugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoolantJugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoolantJugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
