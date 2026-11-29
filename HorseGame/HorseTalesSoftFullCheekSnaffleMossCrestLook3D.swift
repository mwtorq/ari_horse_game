import SceneKit
import UIKit

/// Soft HT SoftFullCheekSnaffleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFullCheekSnaffleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIABlooms(on: root)
        addFIAStems(on: root)
        addFIALeaves(on: root)
        addFIABees(on: root)
        addFIADew(on: root)
        addFIAGrass(on: root)
        addFIAButterfly(on: root)
        addFIAStone(on: root)
        addFIASoil(on: root)
        addFIACloth(on: root)
        addFIABase(on: root)
        addFIAShadow(on: root)
        polishSoftFullCheekSnaffleMossCrestMaterials(on: root)
    }

    private static func addFIABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFullCheekSnaffleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIAStems(on root: SCNNode) {
        if root.childNode(withName: "htFIAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFullCheekSnaffleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFullCheekSnaffleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIABees(on root: SCNNode) {
        if root.childNode(withName: "htFIABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFullCheekSnaffleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIADew(on root: SCNNode) {
        if root.childNode(withName: "htFIADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFullCheekSnaffleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFullCheekSnaffleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFullCheekSnaffleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIAStone(on root: SCNNode) {
        if root.childNode(withName: "htFIAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFullCheekSnaffleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIASoil(on root: SCNNode) {
        if root.childNode(withName: "htFIASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFullCheekSnaffleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIACloth(on root: SCNNode) {
        if root.childNode(withName: "htFIACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFullCheekSnaffleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIABase(on root: SCNNode) {
        if root.childNode(withName: "htFIABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFullCheekSnaffleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFullCheekSnaffleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFullCheekSnaffleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
