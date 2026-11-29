import SceneKit
import UIKit

/// Soft HT SoftWreathBerryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathBerryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFSBlooms(on: root)
        addJFSStems(on: root)
        addJFSLeaves(on: root)
        addJFSBees(on: root)
        addJFSDew(on: root)
        addJFSGrass(on: root)
        addJFSButterfly(on: root)
        addJFSStone(on: root)
        addJFSSoil(on: root)
        addJFSCloth(on: root)
        addJFSBase(on: root)
        addJFSShadow(on: root)
        polishSoftWreathBerryMossCrestMaterials(on: root)
    }

    private static func addJFSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathBerryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFSStems(on root: SCNNode) {
        if root.childNode(withName: "htJFSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathBerryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathBerryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFSBees(on root: SCNNode) {
        if root.childNode(withName: "htJFSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathBerryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFSDew(on root: SCNNode) {
        if root.childNode(withName: "htJFSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathBerryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathBerryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathBerryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFSStone(on root: SCNNode) {
        if root.childNode(withName: "htJFSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathBerryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWreathBerryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWreathBerryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFSBase(on root: SCNNode) {
        if root.childNode(withName: "htJFSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWreathBerryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWreathBerryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathBerryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
