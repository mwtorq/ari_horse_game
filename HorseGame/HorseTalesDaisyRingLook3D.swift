import SceneKit
import UIKit

/// Soft HT DaisyRing accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDaisyRingLook3D {

    static func applyAll(on root: SCNNode) {
        addDaisyPetals(on: root)
        addDaisyCenters(on: root)
        addDaisyStems(on: root)
        addDaisyLeaves(on: root)
        addDaisyBees(on: root)
        addDaisyDew(on: root)
        addDaisyGrass(on: root)
        addDaisyStone(on: root)
        addDaisySoil(on: root)
        addDaisyCloth(on: root)
        addDaisyBase(on: root)
        addDaisyShadow(on: root)
        polishDaisyRingMaterials(on: root)
    }

    private static func addDaisyPetals(on root: SCNNode) {
        if root.childNode(withName: "htDaisyPetals", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaisyPetals"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<10 {
            let pet = GeometryKit3D.daisyRingPetal(index: i)
            let ang = Float(i) * 0.628
            pet.position = SCNVector3(p.x + 0.7 + cos(ang) * 0.25, 0.2, p.z - 0.3 + sin(ang) * 0.25)
            group.addChildNode(pet)
        }
        root.addChildNode(group)
    }
    private static func addDaisyCenters(on root: SCNNode) {
        if root.childNode(withName: "htDaisyCenters", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaisyCenters"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let c = GeometryKit3D.daisyRingCenter(index: i)
            let ang = Float(i) * 1.256
            c.position = SCNVector3(p.x + 0.7 + cos(ang) * 0.2, 0.22, p.z - 0.3 + sin(ang) * 0.2)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }
    private static func addDaisyStems(on root: SCNNode) {
        if root.childNode(withName: "htDaisyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaisyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let s = GeometryKit3D.daisyRingStem(index: i)
            let ang = Float(i) * 1.256
            s.position = SCNVector3(p.x + 0.7 + cos(ang) * 0.2, 0.1, p.z - 0.3 + sin(ang) * 0.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addDaisyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDaisyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaisyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let l = GeometryKit3D.daisyRingLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.08, p.z - 0.25)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDaisyBees(on root: SCNNode) {
        if root.childNode(withName: "htDaisyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaisyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.daisyRingBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.1, 0.35, p.z - 0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDaisyDew(on root: SCNNode) {
        if root.childNode(withName: "htDaisyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaisyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let d = GeometryKit3D.daisyRingDew(index: i)
            d.position = SCNVector3(p.x + 0.65 + Float(i) * 0.08, 0.18, p.z - 0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDaisyGrass(on root: SCNNode) {
        if root.childNode(withName: "htDaisyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaisyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let g = GeometryKit3D.daisyRingGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.1, p.z - 0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDaisyStone(on root: SCNNode) {
        if root.childNode(withName: "htDaisyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaisyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.daisyRingStone(index: i)
            s.position = SCNVector3(p.x + 0.5 + Float(i) * 0.2, 0.05, p.z - 0.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addDaisySoil(on root: SCNNode) {
        if root.childNode(withName: "htDaisySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaisySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.daisyRingSoil()
        s.position = SCNVector3(p.x + 0.7, 0.03, p.z - 0.3)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addDaisyCloth(on root: SCNNode) {
        if root.childNode(withName: "htDaisyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaisyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.daisyRingCloth()
        c.position = SCNVector3(p.x + 0.7, 0.04, p.z - 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDaisyBase(on root: SCNNode) {
        if root.childNode(withName: "htDaisyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaisyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.daisyRingBase()
        b.position = SCNVector3(p.x + 0.7, 0.01, p.z - 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDaisyShadow(on root: SCNNode) {
        if root.childNode(withName: "htDaisyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDaisyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.daisyRingShadow()
        sh.position = SCNVector3(p.x + 0.7, 0.005, p.z - 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDaisyRingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
