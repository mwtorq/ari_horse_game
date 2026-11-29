import SceneKit
import UIKit

/// Soft HT SoftExerciseSheetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExerciseSheetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTQBlooms(on: root)
        addBTQStems(on: root)
        addBTQLeaves(on: root)
        addBTQBees(on: root)
        addBTQDew(on: root)
        addBTQGrass(on: root)
        addBTQButterfly(on: root)
        addBTQStone(on: root)
        addBTQSoil(on: root)
        addBTQCloth(on: root)
        addBTQBase(on: root)
        addBTQShadow(on: root)
        polishSoftExerciseSheetMossCrestMaterials(on: root)
    }

    private static func addBTQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softExerciseSheetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTQStems(on root: SCNNode) {
        if root.childNode(withName: "htBTQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softExerciseSheetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softExerciseSheetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTQBees(on root: SCNNode) {
        if root.childNode(withName: "htBTQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softExerciseSheetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTQDew(on root: SCNNode) {
        if root.childNode(withName: "htBTQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softExerciseSheetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softExerciseSheetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softExerciseSheetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTQStone(on root: SCNNode) {
        if root.childNode(withName: "htBTQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softExerciseSheetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softExerciseSheetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softExerciseSheetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTQBase(on root: SCNNode) {
        if root.childNode(withName: "htBTQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softExerciseSheetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softExerciseSheetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExerciseSheetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
