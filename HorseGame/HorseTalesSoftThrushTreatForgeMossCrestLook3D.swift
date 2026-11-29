import SceneKit
import UIKit

/// Soft HT SoftThrushTreatForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThrushTreatForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZSBlooms(on: root)
        addEZSStems(on: root)
        addEZSLeaves(on: root)
        addEZSBees(on: root)
        addEZSDew(on: root)
        addEZSGrass(on: root)
        addEZSButterfly(on: root)
        addEZSStone(on: root)
        addEZSSoil(on: root)
        addEZSCloth(on: root)
        addEZSBase(on: root)
        addEZSShadow(on: root)
        polishSoftThrushTreatForgeMossCrestMaterials(on: root)
    }

    private static func addEZSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softThrushTreatForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZSStems(on root: SCNNode) {
        if root.childNode(withName: "htEZSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softThrushTreatForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softThrushTreatForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZSBees(on root: SCNNode) {
        if root.childNode(withName: "htEZSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softThrushTreatForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZSDew(on root: SCNNode) {
        if root.childNode(withName: "htEZSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softThrushTreatForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softThrushTreatForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softThrushTreatForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZSStone(on root: SCNNode) {
        if root.childNode(withName: "htEZSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softThrushTreatForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThrushTreatForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThrushTreatForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZSBase(on root: SCNNode) {
        if root.childNode(withName: "htEZSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThrushTreatForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThrushTreatForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThrushTreatForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
