import SceneKit
import UIKit

/// Soft HT SoftBlanketStableMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketStableMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQSBlooms(on: root)
        addHQSStems(on: root)
        addHQSLeaves(on: root)
        addHQSBees(on: root)
        addHQSDew(on: root)
        addHQSGrass(on: root)
        addHQSButterfly(on: root)
        addHQSStone(on: root)
        addHQSSoil(on: root)
        addHQSCloth(on: root)
        addHQSBase(on: root)
        addHQSShadow(on: root)
        polishSoftBlanketStableMossCrestMaterials(on: root)
    }

    private static func addHQSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketStableMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQSStems(on root: SCNNode) {
        if root.childNode(withName: "htHQSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketStableMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketStableMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQSBees(on root: SCNNode) {
        if root.childNode(withName: "htHQSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketStableMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQSDew(on root: SCNNode) {
        if root.childNode(withName: "htHQSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketStableMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketStableMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketStableMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQSStone(on root: SCNNode) {
        if root.childNode(withName: "htHQSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketStableMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlanketStableMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlanketStableMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQSBase(on root: SCNNode) {
        if root.childNode(withName: "htHQSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlanketStableMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlanketStableMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketStableMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
