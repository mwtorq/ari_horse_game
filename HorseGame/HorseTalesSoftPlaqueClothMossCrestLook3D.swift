import SceneKit
import UIKit

/// Soft HT SoftPlaqueClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXTBlooms(on: root)
        addIXTStems(on: root)
        addIXTLeaves(on: root)
        addIXTBees(on: root)
        addIXTDew(on: root)
        addIXTGrass(on: root)
        addIXTButterfly(on: root)
        addIXTStone(on: root)
        addIXTSoil(on: root)
        addIXTCloth(on: root)
        addIXTBase(on: root)
        addIXTShadow(on: root)
        polishSoftPlaqueClothMossCrestMaterials(on: root)
    }

    private static func addIXTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXTStems(on root: SCNNode) {
        if root.childNode(withName: "htIXTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXTBees(on root: SCNNode) {
        if root.childNode(withName: "htIXTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXTDew(on root: SCNNode) {
        if root.childNode(withName: "htIXTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXTStone(on root: SCNNode) {
        if root.childNode(withName: "htIXTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaqueClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaqueClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXTBase(on root: SCNNode) {
        if root.childNode(withName: "htIXTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaqueClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaqueClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
