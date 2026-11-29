import SceneKit
import UIKit

/// Soft HT SoftProtractorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftProtractorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZABlooms(on: root)
        addCZAStems(on: root)
        addCZALeaves(on: root)
        addCZABees(on: root)
        addCZADew(on: root)
        addCZAGrass(on: root)
        addCZAButterfly(on: root)
        addCZAStone(on: root)
        addCZASoil(on: root)
        addCZACloth(on: root)
        addCZABase(on: root)
        addCZAShadow(on: root)
        polishSoftProtractorMossCrestMaterials(on: root)
    }

    private static func addCZABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softProtractorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZAStems(on root: SCNNode) {
        if root.childNode(withName: "htCZAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softProtractorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softProtractorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZABees(on root: SCNNode) {
        if root.childNode(withName: "htCZABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softProtractorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZADew(on root: SCNNode) {
        if root.childNode(withName: "htCZADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softProtractorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softProtractorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softProtractorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZAStone(on root: SCNNode) {
        if root.childNode(withName: "htCZAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softProtractorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZASoil(on root: SCNNode) {
        if root.childNode(withName: "htCZASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softProtractorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZACloth(on root: SCNNode) {
        if root.childNode(withName: "htCZACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softProtractorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZABase(on root: SCNNode) {
        if root.childNode(withName: "htCZABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softProtractorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softProtractorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftProtractorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
