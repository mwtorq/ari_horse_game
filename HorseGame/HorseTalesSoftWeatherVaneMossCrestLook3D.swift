import SceneKit
import UIKit

/// Soft HT SoftWeatherVaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeatherVaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMqeBlooms(on: root)
        addMqeStems(on: root)
        addMqeLeaves(on: root)
        addMqeBees(on: root)
        addMqeDew(on: root)
        addMqeGrass(on: root)
        addMqeButterfly(on: root)
        addMqeStone(on: root)
        addMqeSoil(on: root)
        addMqeCloth(on: root)
        addMqeBase(on: root)
        addMqeShadow(on: root)
        polishSoftWeatherVaneMossCrestMaterials(on: root)
    }

    private static func addMqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqeBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeatherVaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMqeStems(on root: SCNNode) {
        if root.childNode(withName: "htMqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqeStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeatherVaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqeLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeatherVaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMqeBees(on root: SCNNode) {
        if root.childNode(withName: "htMqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqeBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeatherVaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMqeDew(on root: SCNNode) {
        if root.childNode(withName: "htMqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqeDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeatherVaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htMqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqeGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeatherVaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqeButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeatherVaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMqeStone(on root: SCNNode) {
        if root.childNode(withName: "htMqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqeStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeatherVaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htMqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqeSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeatherVaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htMqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqeCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeatherVaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMqeBase(on root: SCNNode) {
        if root.childNode(withName: "htMqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqeBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeatherVaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htMqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqeShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeatherVaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeatherVaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
