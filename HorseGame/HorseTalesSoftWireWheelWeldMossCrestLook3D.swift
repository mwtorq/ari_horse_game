import SceneKit
import UIKit

/// Soft HT SoftWireWheelWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireWheelWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKOBlooms(on: root)
        addEKOStems(on: root)
        addEKOLeaves(on: root)
        addEKOBees(on: root)
        addEKODew(on: root)
        addEKOGrass(on: root)
        addEKOButterfly(on: root)
        addEKOStone(on: root)
        addEKOSoil(on: root)
        addEKOCloth(on: root)
        addEKOBase(on: root)
        addEKOShadow(on: root)
        polishSoftWireWheelWeldMossCrestMaterials(on: root)
    }

    private static func addEKOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireWheelWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKOStems(on root: SCNNode) {
        if root.childNode(withName: "htEKOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireWheelWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireWheelWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKOBees(on root: SCNNode) {
        if root.childNode(withName: "htEKOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireWheelWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKODew(on root: SCNNode) {
        if root.childNode(withName: "htEKODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireWheelWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireWheelWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireWheelWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKOStone(on root: SCNNode) {
        if root.childNode(withName: "htEKOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireWheelWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWireWheelWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWireWheelWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKOBase(on root: SCNNode) {
        if root.childNode(withName: "htEKOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWireWheelWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWireWheelWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireWheelWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
