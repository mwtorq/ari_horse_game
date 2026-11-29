import SceneKit
import UIKit

/// Soft HT SoftManePullBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManePullBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSIBlooms(on: root)
        addFSIStems(on: root)
        addFSILeaves(on: root)
        addFSIBees(on: root)
        addFSIDew(on: root)
        addFSIGrass(on: root)
        addFSIButterfly(on: root)
        addFSIStone(on: root)
        addFSISoil(on: root)
        addFSICloth(on: root)
        addFSIBase(on: root)
        addFSIShadow(on: root)
        polishSoftManePullBarnMossCrestMaterials(on: root)
    }

    private static func addFSIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softManePullBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSIStems(on root: SCNNode) {
        if root.childNode(withName: "htFSIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softManePullBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softManePullBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSIBees(on root: SCNNode) {
        if root.childNode(withName: "htFSIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softManePullBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSIDew(on root: SCNNode) {
        if root.childNode(withName: "htFSIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softManePullBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softManePullBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softManePullBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSIStone(on root: SCNNode) {
        if root.childNode(withName: "htFSIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softManePullBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSISoil(on root: SCNNode) {
        if root.childNode(withName: "htFSISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManePullBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSICloth(on root: SCNNode) {
        if root.childNode(withName: "htFSICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManePullBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSIBase(on root: SCNNode) {
        if root.childNode(withName: "htFSIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManePullBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManePullBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManePullBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
