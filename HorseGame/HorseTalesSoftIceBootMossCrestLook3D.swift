import SceneKit
import UIKit

/// Soft HT SoftIceBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBTBlooms(on: root)
        addBBTStems(on: root)
        addBBTLeaves(on: root)
        addBBTBees(on: root)
        addBBTDew(on: root)
        addBBTGrass(on: root)
        addBBTButterfly(on: root)
        addBBTStone(on: root)
        addBBTSoil(on: root)
        addBBTCloth(on: root)
        addBBTBase(on: root)
        addBBTShadow(on: root)
        polishSoftIceBootMossCrestMaterials(on: root)
    }

    private static func addBBTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBTStems(on root: SCNNode) {
        if root.childNode(withName: "htBBTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBTBees(on root: SCNNode) {
        if root.childNode(withName: "htBBTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBTDew(on root: SCNNode) {
        if root.childNode(withName: "htBBTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBTStone(on root: SCNNode) {
        if root.childNode(withName: "htBBTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIceBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIceBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBTBase(on root: SCNNode) {
        if root.childNode(withName: "htBBTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIceBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIceBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
