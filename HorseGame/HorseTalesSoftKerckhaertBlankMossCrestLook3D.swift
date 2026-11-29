import SceneKit
import UIKit

/// Soft HT SoftKerckhaertBlankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKerckhaertBlankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGWBlooms(on: root)
        addCGWStems(on: root)
        addCGWLeaves(on: root)
        addCGWBees(on: root)
        addCGWDew(on: root)
        addCGWGrass(on: root)
        addCGWButterfly(on: root)
        addCGWStone(on: root)
        addCGWSoil(on: root)
        addCGWCloth(on: root)
        addCGWBase(on: root)
        addCGWShadow(on: root)
        polishSoftKerckhaertBlankMossCrestMaterials(on: root)
    }

    private static func addCGWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softKerckhaertBlankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGWStems(on root: SCNNode) {
        if root.childNode(withName: "htCGWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softKerckhaertBlankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softKerckhaertBlankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGWBees(on root: SCNNode) {
        if root.childNode(withName: "htCGWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softKerckhaertBlankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGWDew(on root: SCNNode) {
        if root.childNode(withName: "htCGWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softKerckhaertBlankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softKerckhaertBlankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softKerckhaertBlankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGWStone(on root: SCNNode) {
        if root.childNode(withName: "htCGWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softKerckhaertBlankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKerckhaertBlankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKerckhaertBlankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGWBase(on root: SCNNode) {
        if root.childNode(withName: "htCGWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKerckhaertBlankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKerckhaertBlankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKerckhaertBlankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
