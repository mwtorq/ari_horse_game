import SceneKit
import UIKit

/// Soft HT SoftRhododendronBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRhododendronBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOABlooms(on: root)
        addAOAStems(on: root)
        addAOALeaves(on: root)
        addAOABees(on: root)
        addAOADew(on: root)
        addAOAGrass(on: root)
        addAOAButterfly(on: root)
        addAOAStone(on: root)
        addAOASoil(on: root)
        addAOACloth(on: root)
        addAOABase(on: root)
        addAOAShadow(on: root)
        polishSoftRhododendronBedMossCrestMaterials(on: root)
    }

    private static func addAOABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRhododendronBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOAStems(on root: SCNNode) {
        if root.childNode(withName: "htAOAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRhododendronBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRhododendronBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOABees(on root: SCNNode) {
        if root.childNode(withName: "htAOABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRhododendronBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOADew(on root: SCNNode) {
        if root.childNode(withName: "htAOADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRhododendronBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRhododendronBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRhododendronBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOAStone(on root: SCNNode) {
        if root.childNode(withName: "htAOAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRhododendronBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOASoil(on root: SCNNode) {
        if root.childNode(withName: "htAOASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRhododendronBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOACloth(on root: SCNNode) {
        if root.childNode(withName: "htAOACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRhododendronBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOABase(on root: SCNNode) {
        if root.childNode(withName: "htAOABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRhododendronBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRhododendronBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRhododendronBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
