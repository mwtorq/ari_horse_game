import SceneKit
import UIKit

/// Soft HT SoftDutchOvenLidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDutchOvenLidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXIBlooms(on: root)
        addDXIStems(on: root)
        addDXILeaves(on: root)
        addDXIBees(on: root)
        addDXIDew(on: root)
        addDXIGrass(on: root)
        addDXIButterfly(on: root)
        addDXIStone(on: root)
        addDXISoil(on: root)
        addDXICloth(on: root)
        addDXIBase(on: root)
        addDXIShadow(on: root)
        polishSoftDutchOvenLidMossCrestMaterials(on: root)
    }

    private static func addDXIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDutchOvenLidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXIStems(on root: SCNNode) {
        if root.childNode(withName: "htDXIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDutchOvenLidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDutchOvenLidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXIBees(on root: SCNNode) {
        if root.childNode(withName: "htDXIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDutchOvenLidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXIDew(on root: SCNNode) {
        if root.childNode(withName: "htDXIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDutchOvenLidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDutchOvenLidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDutchOvenLidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXIStone(on root: SCNNode) {
        if root.childNode(withName: "htDXIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDutchOvenLidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXISoil(on root: SCNNode) {
        if root.childNode(withName: "htDXISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDutchOvenLidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXICloth(on root: SCNNode) {
        if root.childNode(withName: "htDXICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDutchOvenLidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXIBase(on root: SCNNode) {
        if root.childNode(withName: "htDXIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDutchOvenLidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDutchOvenLidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDutchOvenLidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
