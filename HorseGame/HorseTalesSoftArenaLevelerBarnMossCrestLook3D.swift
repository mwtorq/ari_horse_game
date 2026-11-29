import SceneKit
import UIKit

/// Soft HT SoftArenaLevelerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLevelerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZABlooms(on: root)
        addFZAStems(on: root)
        addFZALeaves(on: root)
        addFZABees(on: root)
        addFZADew(on: root)
        addFZAGrass(on: root)
        addFZAButterfly(on: root)
        addFZAStone(on: root)
        addFZASoil(on: root)
        addFZACloth(on: root)
        addFZABase(on: root)
        addFZAShadow(on: root)
        polishSoftArenaLevelerBarnMossCrestMaterials(on: root)
    }

    private static func addFZABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLevelerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZAStems(on root: SCNNode) {
        if root.childNode(withName: "htFZAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLevelerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLevelerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZABees(on root: SCNNode) {
        if root.childNode(withName: "htFZABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLevelerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZADew(on root: SCNNode) {
        if root.childNode(withName: "htFZADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLevelerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLevelerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLevelerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZAStone(on root: SCNNode) {
        if root.childNode(withName: "htFZAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLevelerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZASoil(on root: SCNNode) {
        if root.childNode(withName: "htFZASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaLevelerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZACloth(on root: SCNNode) {
        if root.childNode(withName: "htFZACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaLevelerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZABase(on root: SCNNode) {
        if root.childNode(withName: "htFZABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaLevelerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaLevelerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLevelerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
