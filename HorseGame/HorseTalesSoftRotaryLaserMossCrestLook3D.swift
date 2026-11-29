import SceneKit
import UIKit

/// Soft HT SoftRotaryLaserMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRotaryLaserMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZTBlooms(on: root)
        addCZTStems(on: root)
        addCZTLeaves(on: root)
        addCZTBees(on: root)
        addCZTDew(on: root)
        addCZTGrass(on: root)
        addCZTButterfly(on: root)
        addCZTStone(on: root)
        addCZTSoil(on: root)
        addCZTCloth(on: root)
        addCZTBase(on: root)
        addCZTShadow(on: root)
        polishSoftRotaryLaserMossCrestMaterials(on: root)
    }

    private static func addCZTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZTBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRotaryLaserMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZTStems(on root: SCNNode) {
        if root.childNode(withName: "htCZTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZTStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRotaryLaserMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZTLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRotaryLaserMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZTBees(on root: SCNNode) {
        if root.childNode(withName: "htCZTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZTBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRotaryLaserMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZTDew(on root: SCNNode) {
        if root.childNode(withName: "htCZTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZTDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRotaryLaserMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZTGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRotaryLaserMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZTButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRotaryLaserMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZTStone(on root: SCNNode) {
        if root.childNode(withName: "htCZTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZTStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRotaryLaserMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZTSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRotaryLaserMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZTCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRotaryLaserMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZTBase(on root: SCNNode) {
        if root.childNode(withName: "htCZTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZTBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRotaryLaserMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZTShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRotaryLaserMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRotaryLaserMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
