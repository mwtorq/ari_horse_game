import SceneKit
import UIKit

/// Soft HT SoftKerckhaertDFMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKerckhaertDFMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHEBlooms(on: root)
        addCHEStems(on: root)
        addCHELeaves(on: root)
        addCHEBees(on: root)
        addCHEDew(on: root)
        addCHEGrass(on: root)
        addCHEButterfly(on: root)
        addCHEStone(on: root)
        addCHESoil(on: root)
        addCHECloth(on: root)
        addCHEBase(on: root)
        addCHEShadow(on: root)
        polishSoftKerckhaertDFMossCrestMaterials(on: root)
    }

    private static func addCHEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softKerckhaertDFMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHEStems(on root: SCNNode) {
        if root.childNode(withName: "htCHEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softKerckhaertDFMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softKerckhaertDFMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHEBees(on root: SCNNode) {
        if root.childNode(withName: "htCHEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softKerckhaertDFMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHEDew(on root: SCNNode) {
        if root.childNode(withName: "htCHEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softKerckhaertDFMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softKerckhaertDFMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softKerckhaertDFMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHEStone(on root: SCNNode) {
        if root.childNode(withName: "htCHEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softKerckhaertDFMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHESoil(on root: SCNNode) {
        if root.childNode(withName: "htCHESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKerckhaertDFMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHECloth(on root: SCNNode) {
        if root.childNode(withName: "htCHECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKerckhaertDFMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHEBase(on root: SCNNode) {
        if root.childNode(withName: "htCHEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKerckhaertDFMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKerckhaertDFMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKerckhaertDFMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
