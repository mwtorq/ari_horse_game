import SceneKit
import UIKit

/// Soft HT SoftNumberPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCTBlooms(on: root)
        addBCTStems(on: root)
        addBCTLeaves(on: root)
        addBCTBees(on: root)
        addBCTDew(on: root)
        addBCTGrass(on: root)
        addBCTButterfly(on: root)
        addBCTStone(on: root)
        addBCTSoil(on: root)
        addBCTCloth(on: root)
        addBCTBase(on: root)
        addBCTShadow(on: root)
        polishSoftNumberPinMossCrestMaterials(on: root)
    }

    private static func addBCTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCTStems(on root: SCNNode) {
        if root.childNode(withName: "htBCTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCTBees(on root: SCNNode) {
        if root.childNode(withName: "htBCTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCTDew(on root: SCNNode) {
        if root.childNode(withName: "htBCTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCTStone(on root: SCNNode) {
        if root.childNode(withName: "htBCTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCTBase(on root: SCNNode) {
        if root.childNode(withName: "htBCTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
