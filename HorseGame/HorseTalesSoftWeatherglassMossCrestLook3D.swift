import SceneKit
import UIKit

/// Soft HT SoftWeatherglassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeatherglassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTqeBlooms(on: root)
        addTqeStems(on: root)
        addTqeLeaves(on: root)
        addTqeBees(on: root)
        addTqeDew(on: root)
        addTqeGrass(on: root)
        addTqeButterfly(on: root)
        addTqeStone(on: root)
        addTqeSoil(on: root)
        addTqeCloth(on: root)
        addTqeBase(on: root)
        addTqeShadow(on: root)
        polishSoftWeatherglassMossCrestMaterials(on: root)
    }

    private static func addTqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqeBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeatherglassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTqeStems(on root: SCNNode) {
        if root.childNode(withName: "htTqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqeStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeatherglassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqeLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeatherglassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTqeBees(on root: SCNNode) {
        if root.childNode(withName: "htTqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqeBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeatherglassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTqeDew(on root: SCNNode) {
        if root.childNode(withName: "htTqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqeDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeatherglassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htTqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqeGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeatherglassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqeButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeatherglassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTqeStone(on root: SCNNode) {
        if root.childNode(withName: "htTqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqeStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeatherglassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htTqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqeSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWeatherglassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htTqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqeCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWeatherglassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTqeBase(on root: SCNNode) {
        if root.childNode(withName: "htTqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqeBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWeatherglassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htTqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqeShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWeatherglassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeatherglassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
