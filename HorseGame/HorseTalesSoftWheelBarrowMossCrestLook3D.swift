import SceneKit
import UIKit

/// Soft HT SoftWheelBarrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheelBarrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATSBlooms(on: root)
        addATSStems(on: root)
        addATSLeaves(on: root)
        addATSBees(on: root)
        addATSDew(on: root)
        addATSGrass(on: root)
        addATSButterfly(on: root)
        addATSStone(on: root)
        addATSSoil(on: root)
        addATSCloth(on: root)
        addATSBase(on: root)
        addATSShadow(on: root)
        polishSoftWheelBarrowMossCrestMaterials(on: root)
    }

    private static func addATSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheelBarrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATSStems(on root: SCNNode) {
        if root.childNode(withName: "htATSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheelBarrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheelBarrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATSBees(on root: SCNNode) {
        if root.childNode(withName: "htATSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheelBarrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATSDew(on root: SCNNode) {
        if root.childNode(withName: "htATSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheelBarrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATSGrass(on root: SCNNode) {
        if root.childNode(withName: "htATSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheelBarrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheelBarrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATSStone(on root: SCNNode) {
        if root.childNode(withName: "htATSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheelBarrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATSSoil(on root: SCNNode) {
        if root.childNode(withName: "htATSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWheelBarrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATSCloth(on root: SCNNode) {
        if root.childNode(withName: "htATSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWheelBarrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATSBase(on root: SCNNode) {
        if root.childNode(withName: "htATSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWheelBarrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATSShadow(on root: SCNNode) {
        if root.childNode(withName: "htATSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWheelBarrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheelBarrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
