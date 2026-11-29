import SceneKit
import UIKit

/// Soft HT ArborArch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesArborArchLook3D {

    static func applyAll(on root: SCNNode) {
        addArborPosts(on: root)
        addArborBeam(on: root)
        addArborLattice(on: root)
        addArborVines(on: root)
        addArborBlooms(on: root)
        addArborBench(on: root)
        addArborPath(on: root)
        addArborLantern(on: root)
        addArborPots(on: root)
        addArborRibbon(on: root)
        addArborBase(on: root)
        addArborShadow(on: root)
        polishArborArchMaterials(on: root)
    }

    private static func addArborPosts(on root: SCNNode) {
        if root.childNode(withName: "htArborPosts", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArborPosts"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let post = GeometryKit3D.arborArchPost(index: i)
            post.position = SCNVector3(p.x + Float(i) * 1.2 - 0.6, 0.8, p.z - 2.0)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    private static func addArborBeam(on root: SCNNode) {
        if root.childNode(withName: "htArborBeam", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArborBeam"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.arborArchBeam()
        b.position = SCNVector3(p.x, 1.55, p.z - 2.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addArborLattice(on root: SCNNode) {
        if root.childNode(withName: "htArborLattice", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArborLattice"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let l = GeometryKit3D.arborArchLattice(index: i)
            l.position = SCNVector3(p.x + Float(i) * 0.3 - 0.45, 0.9, p.z - 2.0)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addArborVines(on root: SCNNode) {
        if root.childNode(withName: "htArborVines", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArborVines"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let v = GeometryKit3D.arborArchVine(index: i)
            v.position = SCNVector3(p.x + Float(i) * 0.25 - 0.5, 1.2, p.z - 1.95)
            group.addChildNode(v)
        }
        root.addChildNode(group)
    }

    private static func addArborBlooms(on root: SCNNode) {
        if root.childNode(withName: "htArborBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArborBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<6 {
            let bl = GeometryKit3D.arborArchBloom(index: i)
            bl.position = SCNVector3(p.x + Float(i) * 0.2 - 0.5, 1.4 + Float(i % 2) * 0.1, p.z - 1.9)
            group.addChildNode(bl)
        }
        root.addChildNode(group)
    }

    private static func addArborBench(on root: SCNNode) {
        if root.childNode(withName: "htArborBench", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArborBench"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.arborArchBench()
        b.position = SCNVector3(p.x, 0, p.z - 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addArborPath(on root: SCNNode) {
        if root.childNode(withName: "htArborPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArborPath"
        let p = WorldCoords3D.place(.lawn)
        let path = GeometryKit3D.arborArchPath()
        path.position = SCNVector3(p.x, 0.02, p.z - 2.2)
        group.addChildNode(path)
        root.addChildNode(group)
    }

    private static func addArborLantern(on root: SCNNode) {
        if root.childNode(withName: "htArborLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArborLantern"
        let p = WorldCoords3D.place(.lawn)
        let l = GeometryKit3D.arborArchLantern()
        l.position = SCNVector3(p.x + 0.5, 1.3, p.z - 2.0)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addArborPots(on root: SCNNode) {
        if root.childNode(withName: "htArborPots", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArborPots"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let pot = GeometryKit3D.arborArchPot(index: i)
            pot.position = SCNVector3(p.x + Float(i) * 1.4 - 0.7, 0.1, p.z - 1.7)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    private static func addArborRibbon(on root: SCNNode) {
        if root.childNode(withName: "htArborRibbon", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArborRibbon"
        let p = WorldCoords3D.place(.lawn)
        let r = GeometryKit3D.arborArchRibbon()
        r.position = SCNVector3(p.x, 1.5, p.z - 1.95)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addArborBase(on root: SCNNode) {
        if root.childNode(withName: "htArborBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArborBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.arborArchBase()
        b.position = SCNVector3(p.x, 0.01, p.z - 2.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addArborShadow(on root: SCNNode) {
        if root.childNode(withName: "htArborShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArborShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.arborArchShadow()
        sh.position = SCNVector3(p.x, 0.005, p.z - 2.0)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishArborArchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
