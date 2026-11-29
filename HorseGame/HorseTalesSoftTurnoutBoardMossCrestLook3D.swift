import SceneKit
import UIKit

/// Soft HT SoftTurnoutBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurnoutBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDUBlooms(on: root)
        addBDUStems(on: root)
        addBDULeaves(on: root)
        addBDUBees(on: root)
        addBDUDew(on: root)
        addBDUGrass(on: root)
        addBDUButterfly(on: root)
        addBDUStone(on: root)
        addBDUSoil(on: root)
        addBDUCloth(on: root)
        addBDUBase(on: root)
        addBDUShadow(on: root)
        polishSoftTurnoutBoardMossCrestMaterials(on: root)
    }

    private static func addBDUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurnoutBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDUStems(on root: SCNNode) {
        if root.childNode(withName: "htBDUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurnoutBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurnoutBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDUBees(on root: SCNNode) {
        if root.childNode(withName: "htBDUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurnoutBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDUDew(on root: SCNNode) {
        if root.childNode(withName: "htBDUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurnoutBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurnoutBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurnoutBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDUStone(on root: SCNNode) {
        if root.childNode(withName: "htBDUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurnoutBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurnoutBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurnoutBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDUBase(on root: SCNNode) {
        if root.childNode(withName: "htBDUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurnoutBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurnoutBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurnoutBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
