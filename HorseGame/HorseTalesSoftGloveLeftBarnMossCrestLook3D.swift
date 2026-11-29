import SceneKit
import UIKit

/// Soft HT SoftGloveLeftBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveLeftBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEQBlooms(on: root)
        addIEQStems(on: root)
        addIEQLeaves(on: root)
        addIEQBees(on: root)
        addIEQDew(on: root)
        addIEQGrass(on: root)
        addIEQButterfly(on: root)
        addIEQStone(on: root)
        addIEQSoil(on: root)
        addIEQCloth(on: root)
        addIEQBase(on: root)
        addIEQShadow(on: root)
        polishSoftGloveLeftBarnMossCrestMaterials(on: root)
    }

    private static func addIEQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveLeftBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEQStems(on root: SCNNode) {
        if root.childNode(withName: "htIEQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveLeftBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveLeftBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEQBees(on root: SCNNode) {
        if root.childNode(withName: "htIEQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveLeftBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEQDew(on root: SCNNode) {
        if root.childNode(withName: "htIEQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveLeftBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveLeftBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveLeftBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEQStone(on root: SCNNode) {
        if root.childNode(withName: "htIEQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveLeftBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGloveLeftBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGloveLeftBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEQBase(on root: SCNNode) {
        if root.childNode(withName: "htIEQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGloveLeftBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGloveLeftBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveLeftBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
