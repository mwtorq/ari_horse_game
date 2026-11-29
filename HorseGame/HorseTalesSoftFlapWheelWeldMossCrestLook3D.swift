import SceneKit
import UIKit

/// Soft HT SoftFlapWheelWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlapWheelWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKQBlooms(on: root)
        addEKQStems(on: root)
        addEKQLeaves(on: root)
        addEKQBees(on: root)
        addEKQDew(on: root)
        addEKQGrass(on: root)
        addEKQButterfly(on: root)
        addEKQStone(on: root)
        addEKQSoil(on: root)
        addEKQCloth(on: root)
        addEKQBase(on: root)
        addEKQShadow(on: root)
        polishSoftFlapWheelWeldMossCrestMaterials(on: root)
    }

    private static func addEKQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlapWheelWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKQStems(on root: SCNNode) {
        if root.childNode(withName: "htEKQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlapWheelWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlapWheelWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKQBees(on root: SCNNode) {
        if root.childNode(withName: "htEKQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlapWheelWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKQDew(on root: SCNNode) {
        if root.childNode(withName: "htEKQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlapWheelWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlapWheelWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlapWheelWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKQStone(on root: SCNNode) {
        if root.childNode(withName: "htEKQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlapWheelWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlapWheelWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlapWheelWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKQBase(on root: SCNNode) {
        if root.childNode(withName: "htEKQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlapWheelWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlapWheelWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlapWheelWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
