import SceneKit
import UIKit

/// Soft HT SoftStableShutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableShutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQTBlooms(on: root)
        addGQTStems(on: root)
        addGQTLeaves(on: root)
        addGQTBees(on: root)
        addGQTDew(on: root)
        addGQTGrass(on: root)
        addGQTButterfly(on: root)
        addGQTStone(on: root)
        addGQTSoil(on: root)
        addGQTCloth(on: root)
        addGQTBase(on: root)
        addGQTShadow(on: root)
        polishSoftStableShutMossCrestMaterials(on: root)
    }

    private static func addGQTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableShutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQTStems(on root: SCNNode) {
        if root.childNode(withName: "htGQTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableShutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableShutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQTBees(on root: SCNNode) {
        if root.childNode(withName: "htGQTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableShutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQTDew(on root: SCNNode) {
        if root.childNode(withName: "htGQTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableShutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableShutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableShutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQTStone(on root: SCNNode) {
        if root.childNode(withName: "htGQTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableShutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableShutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableShutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQTBase(on root: SCNNode) {
        if root.childNode(withName: "htGQTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableShutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableShutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableShutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
