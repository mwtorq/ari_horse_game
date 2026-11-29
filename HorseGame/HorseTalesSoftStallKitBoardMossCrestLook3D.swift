import SceneKit
import UIKit

/// Soft HT SoftStallKitBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJTBlooms(on: root)
        addHJTStems(on: root)
        addHJTLeaves(on: root)
        addHJTBees(on: root)
        addHJTDew(on: root)
        addHJTGrass(on: root)
        addHJTButterfly(on: root)
        addHJTStone(on: root)
        addHJTSoil(on: root)
        addHJTCloth(on: root)
        addHJTBase(on: root)
        addHJTShadow(on: root)
        polishSoftStallKitBoardMossCrestMaterials(on: root)
    }

    private static func addHJTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJTStems(on root: SCNNode) {
        if root.childNode(withName: "htHJTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJTBees(on root: SCNNode) {
        if root.childNode(withName: "htHJTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJTDew(on root: SCNNode) {
        if root.childNode(withName: "htHJTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJTStone(on root: SCNNode) {
        if root.childNode(withName: "htHJTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallKitBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallKitBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJTBase(on root: SCNNode) {
        if root.childNode(withName: "htHJTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallKitBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallKitBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
