import SceneKit
import UIKit

/// Soft HT SoftJarCalkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJarCalkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLIBlooms(on: root)
        addGLIStems(on: root)
        addGLILeaves(on: root)
        addGLIBees(on: root)
        addGLIDew(on: root)
        addGLIGrass(on: root)
        addGLIButterfly(on: root)
        addGLIStone(on: root)
        addGLISoil(on: root)
        addGLICloth(on: root)
        addGLIBase(on: root)
        addGLIShadow(on: root)
        polishSoftJarCalkBarnMossCrestMaterials(on: root)
    }

    private static func addGLIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJarCalkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLIStems(on root: SCNNode) {
        if root.childNode(withName: "htGLIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJarCalkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJarCalkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLIBees(on root: SCNNode) {
        if root.childNode(withName: "htGLIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJarCalkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLIDew(on root: SCNNode) {
        if root.childNode(withName: "htGLIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJarCalkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJarCalkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJarCalkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLIStone(on root: SCNNode) {
        if root.childNode(withName: "htGLIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJarCalkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLISoil(on root: SCNNode) {
        if root.childNode(withName: "htGLISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJarCalkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLICloth(on root: SCNNode) {
        if root.childNode(withName: "htGLICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJarCalkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLIBase(on root: SCNNode) {
        if root.childNode(withName: "htGLIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJarCalkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJarCalkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJarCalkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
