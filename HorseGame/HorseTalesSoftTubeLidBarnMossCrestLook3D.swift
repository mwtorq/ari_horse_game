import SceneKit
import UIKit

/// Soft HT SoftTubeLidBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeLidBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSABlooms(on: root)
        addJSAStems(on: root)
        addJSALeaves(on: root)
        addJSABees(on: root)
        addJSADew(on: root)
        addJSAGrass(on: root)
        addJSAButterfly(on: root)
        addJSAStone(on: root)
        addJSASoil(on: root)
        addJSACloth(on: root)
        addJSABase(on: root)
        addJSAShadow(on: root)
        polishSoftTubeLidBarnMossCrestMaterials(on: root)
    }

    private static func addJSABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeLidBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSAStems(on root: SCNNode) {
        if root.childNode(withName: "htJSAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeLidBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeLidBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSABees(on root: SCNNode) {
        if root.childNode(withName: "htJSABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeLidBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSADew(on root: SCNNode) {
        if root.childNode(withName: "htJSADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeLidBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeLidBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeLidBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSAStone(on root: SCNNode) {
        if root.childNode(withName: "htJSAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeLidBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSASoil(on root: SCNNode) {
        if root.childNode(withName: "htJSASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTubeLidBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSACloth(on root: SCNNode) {
        if root.childNode(withName: "htJSACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTubeLidBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSABase(on root: SCNNode) {
        if root.childNode(withName: "htJSABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTubeLidBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTubeLidBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeLidBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
