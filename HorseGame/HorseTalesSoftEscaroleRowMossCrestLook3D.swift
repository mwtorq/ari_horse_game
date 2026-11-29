import SceneKit
import UIKit

/// Soft HT SoftEscaroleRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEscaroleRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIJBlooms(on: root)
        addAIJStems(on: root)
        addAIJLeaves(on: root)
        addAIJBees(on: root)
        addAIJDew(on: root)
        addAIJGrass(on: root)
        addAIJButterfly(on: root)
        addAIJStone(on: root)
        addAIJSoil(on: root)
        addAIJCloth(on: root)
        addAIJBase(on: root)
        addAIJShadow(on: root)
        polishSoftEscaroleRowMossCrestMaterials(on: root)
    }

    private static func addAIJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEscaroleRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIJStems(on root: SCNNode) {
        if root.childNode(withName: "htAIJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEscaroleRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEscaroleRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIJBees(on root: SCNNode) {
        if root.childNode(withName: "htAIJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEscaroleRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIJDew(on root: SCNNode) {
        if root.childNode(withName: "htAIJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEscaroleRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEscaroleRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEscaroleRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIJStone(on root: SCNNode) {
        if root.childNode(withName: "htAIJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEscaroleRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEscaroleRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEscaroleRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIJBase(on root: SCNNode) {
        if root.childNode(withName: "htAIJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEscaroleRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEscaroleRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEscaroleRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
