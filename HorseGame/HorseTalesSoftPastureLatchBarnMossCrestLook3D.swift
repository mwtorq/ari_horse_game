import SceneKit
import UIKit

/// Soft HT SoftPastureLatchBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureLatchBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZABlooms(on: root)
        addGZAStems(on: root)
        addGZALeaves(on: root)
        addGZABees(on: root)
        addGZADew(on: root)
        addGZAGrass(on: root)
        addGZAButterfly(on: root)
        addGZAStone(on: root)
        addGZASoil(on: root)
        addGZACloth(on: root)
        addGZABase(on: root)
        addGZAShadow(on: root)
        polishSoftPastureLatchBarnMossCrestMaterials(on: root)
    }

    private static func addGZABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureLatchBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZAStems(on root: SCNNode) {
        if root.childNode(withName: "htGZAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureLatchBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureLatchBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZABees(on root: SCNNode) {
        if root.childNode(withName: "htGZABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureLatchBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZADew(on root: SCNNode) {
        if root.childNode(withName: "htGZADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureLatchBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureLatchBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureLatchBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZAStone(on root: SCNNode) {
        if root.childNode(withName: "htGZAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureLatchBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZASoil(on root: SCNNode) {
        if root.childNode(withName: "htGZASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPastureLatchBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZACloth(on root: SCNNode) {
        if root.childNode(withName: "htGZACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPastureLatchBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZABase(on root: SCNNode) {
        if root.childNode(withName: "htGZABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPastureLatchBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPastureLatchBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureLatchBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
