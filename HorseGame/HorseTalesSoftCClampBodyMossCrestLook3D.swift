import SceneKit
import UIKit

/// Soft HT SoftCClampBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCClampBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUSBlooms(on: root)
        addEUSStems(on: root)
        addEUSLeaves(on: root)
        addEUSBees(on: root)
        addEUSDew(on: root)
        addEUSGrass(on: root)
        addEUSButterfly(on: root)
        addEUSStone(on: root)
        addEUSSoil(on: root)
        addEUSCloth(on: root)
        addEUSBase(on: root)
        addEUSShadow(on: root)
        polishSoftCClampBodyMossCrestMaterials(on: root)
    }

    private static func addEUSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCClampBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUSStems(on root: SCNNode) {
        if root.childNode(withName: "htEUSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCClampBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCClampBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUSBees(on root: SCNNode) {
        if root.childNode(withName: "htEUSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCClampBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUSDew(on root: SCNNode) {
        if root.childNode(withName: "htEUSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCClampBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCClampBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCClampBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUSStone(on root: SCNNode) {
        if root.childNode(withName: "htEUSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCClampBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCClampBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCClampBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUSBase(on root: SCNNode) {
        if root.childNode(withName: "htEUSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCClampBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCClampBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCClampBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
