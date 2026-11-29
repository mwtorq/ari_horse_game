import SceneKit
import UIKit

/// Soft HT clothesline accents at lawn — posts, line, pegs, basket, washboard, sheets.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesClotheslineLook3D {

    static func applyAll(on root: SCNNode) {
        addLinePosts(on: root)
        addClothesLine(on: root)
        addPegBag(on: root)
        addLaundryBasket(on: root)
        addWashboard(on: root)
        addHangingSheets(on: root)
        addSoapCrate(on: root)
        addPropPole(on: root)
        addClothesPegs(on: root)
        addIroningBoard(on: root)
        addStarchBottle(on: root)
        addDryingRack(on: root)
        polishClotheslineMaterials(on: root)
    }

    private static func addLinePosts(on root: SCNNode) {
        if root.childNode(withName: "htLinePosts", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLinePosts"
        let p = WorldCoords3D.place(.lawn)
        let posts = GeometryKit3D.clotheslinePosts()
        posts.position = SCNVector3(p.x + 5.0, 0, p.z - 3.0)
        group.addChildNode(posts); root.addChildNode(group)
    }

    private static func addClothesLine(on root: SCNNode) {
        if root.childNode(withName: "htClothesLine", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClothesLine"
        let p = WorldCoords3D.place(.lawn)
        let line = GeometryKit3D.clothesLineWire()
        line.position = SCNVector3(p.x + 5.0, 1.8, p.z - 3.0)
        group.addChildNode(line); root.addChildNode(group)
    }

    private static func addPegBag(on root: SCNNode) {
        if root.childNode(withName: "htPegBag", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPegBag"
        let p = WorldCoords3D.place(.lawn)
        let bag = GeometryKit3D.clothespinBag()
        bag.position = SCNVector3(p.x + 4.0, 0, p.z - 2.5)
        group.addChildNode(bag); root.addChildNode(group)
    }

    private static func addLaundryBasket(on root: SCNNode) {
        if root.childNode(withName: "htLaundryBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaundryBasket"
        let p = WorldCoords3D.place(.lawn)
        let basket = GeometryKit3D.laundryBasket()
        basket.position = SCNVector3(p.x + 4.5, 0, p.z - 2.2)
        group.addChildNode(basket); root.addChildNode(group)
    }

    private static func addWashboard(on root: SCNNode) {
        if root.childNode(withName: "htWashboard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWashboard"
        let p = WorldCoords3D.place(.lawn)
        let board = GeometryKit3D.washBoard()
        board.position = SCNVector3(p.x + 3.5, 0.5, p.z - 2.8)
        board.eulerAngles.x = -0.3
        group.addChildNode(board); root.addChildNode(group)
    }

    private static func addHangingSheets(on root: SCNNode) {
        if root.childNode(withName: "htHangSheets", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHangSheets"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let sheet = GeometryKit3D.hangingLaundry(index: i)
            sheet.position = SCNVector3(p.x + 3.5 + Float(i) * 1.2, 1.5, p.z - 3.0)
            group.addChildNode(sheet)
        }
        root.addChildNode(group)
    }

    private static func addSoapCrate(on root: SCNNode) {
        if root.childNode(withName: "htSoapCrate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoapCrate"
        let p = WorldCoords3D.place(.lawn)
        let crate = GeometryKit3D.soapCrate()
        crate.position = SCNVector3(p.x + 3.8, 0, p.z - 3.5)
        group.addChildNode(crate); root.addChildNode(group)
    }

    private static func addPropPole(on root: SCNNode) {
        if root.childNode(withName: "htPropPole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPropPole"
        let p = WorldCoords3D.place(.lawn)
        let pole = GeometryKit3D.clotheslinePropPole()
        pole.position = SCNVector3(p.x + 5.0, 0, p.z - 3.0)
        group.addChildNode(pole); root.addChildNode(group)
    }

    private static func addIroningBoard(on root: SCNNode) {
        if root.childNode(withName: "htIroningBoard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIroningBoard"
        let p = WorldCoords3D.place(.lawn)
        let board = GeometryKit3D.ironingBoard()
        board.position = SCNVector3(p.x + 6.5, 0, p.z - 2.5)
        group.addChildNode(board); root.addChildNode(group)
    }

    private static func addStarchBottle(on root: SCNNode) {
        if root.childNode(withName: "htStarchBottle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarchBottle"
        let p = WorldCoords3D.place(.lawn)
        let bottle = GeometryKit3D.starchBottle()
        bottle.position = SCNVector3(p.x + 6.2, 0.85, p.z - 2.3)
        group.addChildNode(bottle); root.addChildNode(group)
    }

    private static func addDryingRack(on root: SCNNode) {
        if root.childNode(withName: "htDryingRack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDryingRack"
        let p = WorldCoords3D.place(.lawn)
        let rack = GeometryKit3D.foldingDryingRack()
        rack.position = SCNVector3(p.x + 7.0, 0, p.z - 3.5)
        group.addChildNode(rack); root.addChildNode(group)
    }

    private static func polishClotheslineMaterials(on root: SCNNode) {
        let names = [
            "htLinePosts", "htClothesLine", "htPegBag", "htLaundryBasket",
            "htWashboard", "htHangSheets", "htSoapCrate", "htPropPole",
            "htIroningBoard", "htStarchBottle", "htDryingRack",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("sheet") || n.contains("cloth") || n.contains("laundry") {
                        mat.roughness.contents = NSNumber(value: 0.92)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.04)
                    }
                }
            }
        }
    }
}
