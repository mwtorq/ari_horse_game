import SceneKit
import UIKit

/// Soft HT SoftBabyPowderBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBabyPowderBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTABlooms(on: root)
        addFTAStems(on: root)
        addFTALeaves(on: root)
        addFTABees(on: root)
        addFTADew(on: root)
        addFTAGrass(on: root)
        addFTAButterfly(on: root)
        addFTAStone(on: root)
        addFTASoil(on: root)
        addFTACloth(on: root)
        addFTABase(on: root)
        addFTAShadow(on: root)
        polishSoftBabyPowderBarnMossCrestMaterials(on: root)
    }

    private static func addFTABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBabyPowderBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTAStems(on root: SCNNode) {
        if root.childNode(withName: "htFTAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBabyPowderBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBabyPowderBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTABees(on root: SCNNode) {
        if root.childNode(withName: "htFTABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBabyPowderBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTADew(on root: SCNNode) {
        if root.childNode(withName: "htFTADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBabyPowderBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBabyPowderBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBabyPowderBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTAStone(on root: SCNNode) {
        if root.childNode(withName: "htFTAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBabyPowderBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTASoil(on root: SCNNode) {
        if root.childNode(withName: "htFTASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBabyPowderBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTACloth(on root: SCNNode) {
        if root.childNode(withName: "htFTACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBabyPowderBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTABase(on root: SCNNode) {
        if root.childNode(withName: "htFTABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBabyPowderBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBabyPowderBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBabyPowderBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
