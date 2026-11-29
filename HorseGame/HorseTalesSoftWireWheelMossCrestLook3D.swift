import SceneKit
import UIKit

/// Soft HT SoftWireWheelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireWheelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCENBlooms(on: root)
        addCENStems(on: root)
        addCENLeaves(on: root)
        addCENBees(on: root)
        addCENDew(on: root)
        addCENGrass(on: root)
        addCENButterfly(on: root)
        addCENStone(on: root)
        addCENSoil(on: root)
        addCENCloth(on: root)
        addCENBase(on: root)
        addCENShadow(on: root)
        polishSoftWireWheelMossCrestMaterials(on: root)
    }

    private static func addCENBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCENBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCENBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireWheelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCENStems(on root: SCNNode) {
        if root.childNode(withName: "htCENStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCENStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireWheelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCENLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCENLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCENLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireWheelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCENBees(on root: SCNNode) {
        if root.childNode(withName: "htCENBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCENBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireWheelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCENDew(on root: SCNNode) {
        if root.childNode(withName: "htCENDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCENDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireWheelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCENGrass(on root: SCNNode) {
        if root.childNode(withName: "htCENGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCENGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireWheelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCENButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCENButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCENButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireWheelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCENStone(on root: SCNNode) {
        if root.childNode(withName: "htCENStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCENStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireWheelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCENSoil(on root: SCNNode) {
        if root.childNode(withName: "htCENSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCENSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWireWheelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCENCloth(on root: SCNNode) {
        if root.childNode(withName: "htCENCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCENCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWireWheelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCENBase(on root: SCNNode) {
        if root.childNode(withName: "htCENBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCENBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWireWheelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCENShadow(on root: SCNNode) {
        if root.childNode(withName: "htCENShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCENShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWireWheelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireWheelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
