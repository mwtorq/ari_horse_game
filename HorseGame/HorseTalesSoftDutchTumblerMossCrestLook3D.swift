import SceneKit
import UIKit

/// Soft HT SoftDutchTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDutchTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRTBlooms(on: root)
        addBRTStems(on: root)
        addBRTLeaves(on: root)
        addBRTBees(on: root)
        addBRTDew(on: root)
        addBRTGrass(on: root)
        addBRTButterfly(on: root)
        addBRTStone(on: root)
        addBRTSoil(on: root)
        addBRTCloth(on: root)
        addBRTBase(on: root)
        addBRTShadow(on: root)
        polishSoftDutchTumblerMossCrestMaterials(on: root)
    }

    private static func addBRTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDutchTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRTStems(on root: SCNNode) {
        if root.childNode(withName: "htBRTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDutchTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDutchTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRTBees(on root: SCNNode) {
        if root.childNode(withName: "htBRTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDutchTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRTDew(on root: SCNNode) {
        if root.childNode(withName: "htBRTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDutchTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDutchTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDutchTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRTStone(on root: SCNNode) {
        if root.childNode(withName: "htBRTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDutchTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDutchTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDutchTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRTBase(on root: SCNNode) {
        if root.childNode(withName: "htBRTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDutchTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDutchTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDutchTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
