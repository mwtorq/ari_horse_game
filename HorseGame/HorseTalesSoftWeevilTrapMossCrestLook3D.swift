import SceneKit
import UIKit

/// Soft HT SoftWeevilTrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeevilTrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGSBlooms(on: root)
        addBGSStems(on: root)
        addBGSLeaves(on: root)
        addBGSBees(on: root)
        addBGSDew(on: root)
        addBGSGrass(on: root)
        addBGSButterfly(on: root)
        addBGSStone(on: root)
        addBGSSoil(on: root)
        addBGSCloth(on: root)
        addBGSBase(on: root)
        addBGSShadow(on: root)
        polishSoftWeevilTrapMossCrestMaterials(on: root)
    }

    private static func addBGSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeevilTrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGSStems(on root: SCNNode) {
        if root.childNode(withName: "htBGSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeevilTrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeevilTrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGSBees(on root: SCNNode) {
        if root.childNode(withName: "htBGSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeevilTrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGSDew(on root: SCNNode) {
        if root.childNode(withName: "htBGSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeevilTrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeevilTrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeevilTrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGSStone(on root: SCNNode) {
        if root.childNode(withName: "htBGSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeevilTrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWeevilTrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWeevilTrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGSBase(on root: SCNNode) {
        if root.childNode(withName: "htBGSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWeevilTrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWeevilTrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeevilTrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
