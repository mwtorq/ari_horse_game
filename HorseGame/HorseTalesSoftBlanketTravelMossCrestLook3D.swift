import SceneKit
import UIKit

/// Soft HT SoftBlanketTravelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketTravelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQTBlooms(on: root)
        addHQTStems(on: root)
        addHQTLeaves(on: root)
        addHQTBees(on: root)
        addHQTDew(on: root)
        addHQTGrass(on: root)
        addHQTButterfly(on: root)
        addHQTStone(on: root)
        addHQTSoil(on: root)
        addHQTCloth(on: root)
        addHQTBase(on: root)
        addHQTShadow(on: root)
        polishSoftBlanketTravelMossCrestMaterials(on: root)
    }

    private static func addHQTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketTravelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQTStems(on root: SCNNode) {
        if root.childNode(withName: "htHQTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketTravelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketTravelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQTBees(on root: SCNNode) {
        if root.childNode(withName: "htHQTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketTravelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQTDew(on root: SCNNode) {
        if root.childNode(withName: "htHQTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketTravelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketTravelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketTravelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQTStone(on root: SCNNode) {
        if root.childNode(withName: "htHQTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketTravelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketTravelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketTravelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQTBase(on root: SCNNode) {
        if root.childNode(withName: "htHQTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketTravelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketTravelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketTravelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
