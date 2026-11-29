import SceneKit
import UIKit

/// Soft HT SoftProduceWagonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftProduceWagonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZTBlooms(on: root)
        addBZTStems(on: root)
        addBZTLeaves(on: root)
        addBZTBees(on: root)
        addBZTDew(on: root)
        addBZTGrass(on: root)
        addBZTButterfly(on: root)
        addBZTStone(on: root)
        addBZTSoil(on: root)
        addBZTCloth(on: root)
        addBZTBase(on: root)
        addBZTShadow(on: root)
        polishSoftProduceWagonMossCrestMaterials(on: root)
    }

    private static func addBZTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZTBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softProduceWagonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZTStems(on root: SCNNode) {
        if root.childNode(withName: "htBZTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZTStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softProduceWagonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZTLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softProduceWagonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZTBees(on root: SCNNode) {
        if root.childNode(withName: "htBZTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZTBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softProduceWagonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZTDew(on root: SCNNode) {
        if root.childNode(withName: "htBZTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZTDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softProduceWagonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZTGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softProduceWagonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZTButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softProduceWagonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZTStone(on root: SCNNode) {
        if root.childNode(withName: "htBZTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZTStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softProduceWagonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZTSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softProduceWagonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZTCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softProduceWagonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZTBase(on root: SCNNode) {
        if root.childNode(withName: "htBZTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZTBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softProduceWagonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZTShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softProduceWagonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftProduceWagonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
