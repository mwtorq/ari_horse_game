import SceneKit
import UIKit

/// Soft HT SoftTravelingSprinklerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTravelingSprinklerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNTBlooms(on: root)
        addDNTStems(on: root)
        addDNTLeaves(on: root)
        addDNTBees(on: root)
        addDNTDew(on: root)
        addDNTGrass(on: root)
        addDNTButterfly(on: root)
        addDNTStone(on: root)
        addDNTSoil(on: root)
        addDNTCloth(on: root)
        addDNTBase(on: root)
        addDNTShadow(on: root)
        polishSoftTravelingSprinklerMossCrestMaterials(on: root)
    }

    private static func addDNTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTravelingSprinklerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNTStems(on root: SCNNode) {
        if root.childNode(withName: "htDNTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTravelingSprinklerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTravelingSprinklerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNTBees(on root: SCNNode) {
        if root.childNode(withName: "htDNTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTravelingSprinklerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNTDew(on root: SCNNode) {
        if root.childNode(withName: "htDNTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTravelingSprinklerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTravelingSprinklerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTravelingSprinklerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNTStone(on root: SCNNode) {
        if root.childNode(withName: "htDNTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTravelingSprinklerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTravelingSprinklerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTravelingSprinklerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNTBase(on root: SCNNode) {
        if root.childNode(withName: "htDNTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTravelingSprinklerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTravelingSprinklerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTravelingSprinklerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
