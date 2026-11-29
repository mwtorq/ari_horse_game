import SceneKit
import UIKit

/// Soft HT SoftWeatherRadioMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeatherRadioMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBOBlooms(on: root)
        addEBOStems(on: root)
        addEBOLeaves(on: root)
        addEBOBees(on: root)
        addEBODew(on: root)
        addEBOGrass(on: root)
        addEBOButterfly(on: root)
        addEBOStone(on: root)
        addEBOSoil(on: root)
        addEBOCloth(on: root)
        addEBOBase(on: root)
        addEBOShadow(on: root)
        polishSoftWeatherRadioMossCrestMaterials(on: root)
    }

    private static func addEBOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeatherRadioMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBOStems(on root: SCNNode) {
        if root.childNode(withName: "htEBOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeatherRadioMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeatherRadioMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBOBees(on root: SCNNode) {
        if root.childNode(withName: "htEBOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeatherRadioMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBODew(on root: SCNNode) {
        if root.childNode(withName: "htEBODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeatherRadioMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeatherRadioMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeatherRadioMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBOStone(on root: SCNNode) {
        if root.childNode(withName: "htEBOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeatherRadioMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWeatherRadioMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWeatherRadioMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBOBase(on root: SCNNode) {
        if root.childNode(withName: "htEBOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWeatherRadioMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWeatherRadioMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeatherRadioMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
