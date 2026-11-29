import SceneKit
import UIKit

/// Soft HT SoftBallPeenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBallPeenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDPBlooms(on: root)
        addCDPStems(on: root)
        addCDPLeaves(on: root)
        addCDPBees(on: root)
        addCDPDew(on: root)
        addCDPGrass(on: root)
        addCDPButterfly(on: root)
        addCDPStone(on: root)
        addCDPSoil(on: root)
        addCDPCloth(on: root)
        addCDPBase(on: root)
        addCDPShadow(on: root)
        polishSoftBallPeenMossCrestMaterials(on: root)
    }

    private static func addCDPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDPBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBallPeenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDPStems(on root: SCNNode) {
        if root.childNode(withName: "htCDPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDPStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBallPeenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDPLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBallPeenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDPBees(on root: SCNNode) {
        if root.childNode(withName: "htCDPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDPBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBallPeenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDPDew(on root: SCNNode) {
        if root.childNode(withName: "htCDPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDPDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBallPeenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDPGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBallPeenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDPButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBallPeenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDPStone(on root: SCNNode) {
        if root.childNode(withName: "htCDPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDPStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBallPeenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDPSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBallPeenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDPCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBallPeenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDPBase(on root: SCNNode) {
        if root.childNode(withName: "htCDPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDPBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBallPeenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDPShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBallPeenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBallPeenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
