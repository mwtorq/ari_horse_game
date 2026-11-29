import SceneKit
import UIKit

/// Soft HT SoftBallPeenHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBallPeenHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAGBlooms(on: root)
        addDAGStems(on: root)
        addDAGLeaves(on: root)
        addDAGBees(on: root)
        addDAGDew(on: root)
        addDAGGrass(on: root)
        addDAGButterfly(on: root)
        addDAGStone(on: root)
        addDAGSoil(on: root)
        addDAGCloth(on: root)
        addDAGBase(on: root)
        addDAGShadow(on: root)
        polishSoftBallPeenHammerMossCrestMaterials(on: root)
    }

    private static func addDAGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBallPeenHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAGStems(on root: SCNNode) {
        if root.childNode(withName: "htDAGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBallPeenHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBallPeenHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAGBees(on root: SCNNode) {
        if root.childNode(withName: "htDAGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBallPeenHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAGDew(on root: SCNNode) {
        if root.childNode(withName: "htDAGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBallPeenHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBallPeenHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBallPeenHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAGStone(on root: SCNNode) {
        if root.childNode(withName: "htDAGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBallPeenHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBallPeenHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBallPeenHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAGBase(on root: SCNNode) {
        if root.childNode(withName: "htDAGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBallPeenHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBallPeenHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBallPeenHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
