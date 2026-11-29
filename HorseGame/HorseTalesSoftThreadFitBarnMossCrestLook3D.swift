import SceneKit
import UIKit

/// Soft HT SoftThreadFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZABlooms(on: root)
        addJZAStems(on: root)
        addJZALeaves(on: root)
        addJZABees(on: root)
        addJZADew(on: root)
        addJZAGrass(on: root)
        addJZAButterfly(on: root)
        addJZAStone(on: root)
        addJZASoil(on: root)
        addJZACloth(on: root)
        addJZABase(on: root)
        addJZAShadow(on: root)
        polishSoftThreadFitBarnMossCrestMaterials(on: root)
    }

    private static func addJZABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZAStems(on root: SCNNode) {
        if root.childNode(withName: "htJZAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZABees(on root: SCNNode) {
        if root.childNode(withName: "htJZABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZADew(on root: SCNNode) {
        if root.childNode(withName: "htJZADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZAStone(on root: SCNNode) {
        if root.childNode(withName: "htJZAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZASoil(on root: SCNNode) {
        if root.childNode(withName: "htJZASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThreadFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZACloth(on root: SCNNode) {
        if root.childNode(withName: "htJZACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThreadFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZABase(on root: SCNNode) {
        if root.childNode(withName: "htJZABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThreadFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThreadFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
