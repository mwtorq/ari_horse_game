import SceneKit
import UIKit

/// Soft HT SoftDogLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDogLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDohBlooms(on: root)
        addDohStems(on: root)
        addDohLeaves(on: root)
        addDohBees(on: root)
        addDohDew(on: root)
        addDohGrass(on: root)
        addDohButterfly(on: root)
        addDohStone(on: root)
        addDohSoil(on: root)
        addDohCloth(on: root)
        addDohBase(on: root)
        addDohShadow(on: root)
        polishSoftDogLichenCrestMaterials(on: root)
    }

    private static func addDohBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDohBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDohBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDogLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDohStems(on root: SCNNode) {
        if root.childNode(withName: "htDohStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDohStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDogLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDohLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDohLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDohLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDogLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDohBees(on root: SCNNode) {
        if root.childNode(withName: "htDohBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDohBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDogLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDohDew(on root: SCNNode) {
        if root.childNode(withName: "htDohDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDohDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDogLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDohGrass(on root: SCNNode) {
        if root.childNode(withName: "htDohGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDohGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDogLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDohButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDohButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDohButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDogLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDohStone(on root: SCNNode) {
        if root.childNode(withName: "htDohStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDohStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDogLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDohSoil(on root: SCNNode) {
        if root.childNode(withName: "htDohSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDohSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDogLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDohCloth(on root: SCNNode) {
        if root.childNode(withName: "htDohCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDohCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDogLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDohBase(on root: SCNNode) {
        if root.childNode(withName: "htDohBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDohBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDogLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDohShadow(on root: SCNNode) {
        if root.childNode(withName: "htDohShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDohShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDogLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDogLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
