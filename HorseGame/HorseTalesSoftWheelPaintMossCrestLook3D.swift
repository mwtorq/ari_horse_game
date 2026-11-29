import SceneKit
import UIKit

/// Soft HT SoftWheelPaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheelPaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQOBlooms(on: root)
        addEQOStems(on: root)
        addEQOLeaves(on: root)
        addEQOBees(on: root)
        addEQODew(on: root)
        addEQOGrass(on: root)
        addEQOButterfly(on: root)
        addEQOStone(on: root)
        addEQOSoil(on: root)
        addEQOCloth(on: root)
        addEQOBase(on: root)
        addEQOShadow(on: root)
        polishSoftWheelPaintMossCrestMaterials(on: root)
    }

    private static func addEQOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheelPaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQOStems(on root: SCNNode) {
        if root.childNode(withName: "htEQOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheelPaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheelPaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQOBees(on root: SCNNode) {
        if root.childNode(withName: "htEQOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheelPaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQODew(on root: SCNNode) {
        if root.childNode(withName: "htEQODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheelPaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheelPaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheelPaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQOStone(on root: SCNNode) {
        if root.childNode(withName: "htEQOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheelPaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelPaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelPaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQOBase(on root: SCNNode) {
        if root.childNode(withName: "htEQOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelPaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelPaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheelPaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
