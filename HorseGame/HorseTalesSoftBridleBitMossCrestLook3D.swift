import SceneKit
import UIKit

/// Soft HT SoftBridleBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNTBlooms(on: root)
        addHNTStems(on: root)
        addHNTLeaves(on: root)
        addHNTBees(on: root)
        addHNTDew(on: root)
        addHNTGrass(on: root)
        addHNTButterfly(on: root)
        addHNTStone(on: root)
        addHNTSoil(on: root)
        addHNTCloth(on: root)
        addHNTBase(on: root)
        addHNTShadow(on: root)
        polishSoftBridleBitMossCrestMaterials(on: root)
    }

    private static func addHNTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNTStems(on root: SCNNode) {
        if root.childNode(withName: "htHNTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNTBees(on root: SCNNode) {
        if root.childNode(withName: "htHNTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNTDew(on root: SCNNode) {
        if root.childNode(withName: "htHNTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNTStone(on root: SCNNode) {
        if root.childNode(withName: "htHNTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNTBase(on root: SCNNode) {
        if root.childNode(withName: "htHNTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
