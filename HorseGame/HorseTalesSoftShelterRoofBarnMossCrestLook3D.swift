import SceneKit
import UIKit

/// Soft HT SoftShelterRoofBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShelterRoofBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYABlooms(on: root)
        addFYAStems(on: root)
        addFYALeaves(on: root)
        addFYABees(on: root)
        addFYADew(on: root)
        addFYAGrass(on: root)
        addFYAButterfly(on: root)
        addFYAStone(on: root)
        addFYASoil(on: root)
        addFYACloth(on: root)
        addFYABase(on: root)
        addFYAShadow(on: root)
        polishSoftShelterRoofBarnMossCrestMaterials(on: root)
    }

    private static func addFYABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShelterRoofBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYAStems(on root: SCNNode) {
        if root.childNode(withName: "htFYAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShelterRoofBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShelterRoofBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYABees(on root: SCNNode) {
        if root.childNode(withName: "htFYABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShelterRoofBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYADew(on root: SCNNode) {
        if root.childNode(withName: "htFYADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShelterRoofBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShelterRoofBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShelterRoofBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYAStone(on root: SCNNode) {
        if root.childNode(withName: "htFYAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShelterRoofBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYASoil(on root: SCNNode) {
        if root.childNode(withName: "htFYASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShelterRoofBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYACloth(on root: SCNNode) {
        if root.childNode(withName: "htFYACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShelterRoofBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYABase(on root: SCNNode) {
        if root.childNode(withName: "htFYABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShelterRoofBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShelterRoofBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShelterRoofBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
